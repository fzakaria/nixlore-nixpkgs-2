From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Sat, 24 Jun 2023 09:30:39 +0000
Message-ID: <239389.c1605333738@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1605333738
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure kirigami is necessary? I can't find any references to it in the code. It might be used by Maliit?

Yes. Without it (also without maliit-keyboard), the greeter shows up for ~0.5s before returning to getty. I guess it might be kwin: https://invent.kde.org/plasma/kwin/-/blob/v5.27.6/CMakeLists.txt?ref_type=tags#L129
