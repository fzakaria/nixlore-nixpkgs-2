From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop Qt 5.12 and 5.14
Date: Fri, 25 Nov 2022 09:25:42 +0000
Message-ID: <201765.c1327204198@nixpkgs.nixlore.dev>
In-Reply-To: <201765@nixpkgs.nixlore.dev>
References: <201765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201765#issuecomment-1327204198
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried updating mythtv, v32 should be buildable with Qt 5.15, but it fails to link its own vendored ffmpeg and I don't want to dig into 15k lines of bash that are their build system. WIP patch if anyone wants to continue: https://termbin.com/e1o6
