From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noisetorch: init
Date: Fri, 05 Mar 2021 16:49:09 +0000
Message-ID: <114015.c791543221@nixpkgs.nixlore.dev>
In-Reply-To: <114015@nixpkgs.nixlore.dev>
References: <114015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114015#issuecomment-791543221
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I think your code does what was intended, but it would be interesting to enable noisetorch as a `systemd` service, so when the `programs.noisetorch` is enabled then the noisetorch is started automatically. 
The `pulse audio` is a user service, so `noisetorch` should be also a user service.
