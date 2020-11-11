From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea cannot use Postfix sendmail
Date: Wed, 11 Nov 2020 13:52:44 +0000
Message-ID: <103446.c725435195@nixpkgs.nixlore.dev>
In-Reply-To: <103446@nixpkgs.nixlore.dev>
References: <103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103446#issuecomment-725435195
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further inspection, however, it seems as if `PrivateDevices` (which implies `NoNewPrivileges` which breaks the setuid) was already present in https://github.com/NixOS/nixpkgs/commit/e42036ee0e77ba7c5cfae572aefa768c06623c64 which is part of 20.03.
