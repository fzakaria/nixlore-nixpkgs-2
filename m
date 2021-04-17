From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: init at 0.1, add service module
Date: Sat, 17 Apr 2021 13:38:30 +0000
Message-ID: <97972.c821824070@nixpkgs.nixlore.dev>
In-Reply-To: <97972@nixpkgs.nixlore.dev>
References: <97972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97972#issuecomment-821824070
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not that assertion being in `mkIf cfg.enable` make it only trigger when user enabled p-p-d?
