From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Tue, 06 Apr 2021 10:29:16 +0000
Message-ID: <118365.c814011834@nixpkgs.nixlore.dev>
In-Reply-To: <118365@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#issuecomment-814011834
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been doing some digging in the code and I think the failing datetime test I'm seeing is an upstream thing (and I've created an issue for it https://gitlab.gnome.org/GNOME/tracker/-/issues/292). So maybe it's best to indeed disable the two tests that I patched out for now, but perhaps there is a nicer way to tell Meson to skip the tests?
