From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catatonit: init at 0.1.5, fix podman --init
Date: Tue, 02 Mar 2021 09:24:11 +0000
Message-ID: <114821.c788759658@nixpkgs.nixlore.dev>
In-Reply-To: <114821@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821#issuecomment-788759658
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a check to ensure that the executable is statically linked, because it won't work inside a container otherwise. Using `readelf -d | grep` feels kind of sketchy though. Does anybody know a better way to do it?
