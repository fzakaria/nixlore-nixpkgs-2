From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Tue, 19 Apr 2022 13:42:16 +0000
Message-ID: <162738.c1102672912@nixpkgs.nixlore.dev>
In-Reply-To: <162738@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#issuecomment-1102672912
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus ah, yeah, I forgot to default `XDG_DATA_HOME` within the script, and your system apparently does not have it set... I'll fix that.
