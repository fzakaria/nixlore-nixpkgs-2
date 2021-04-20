From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Core dump at login when using `services.xserver.extraLayouts`
Date: Tue, 20 Apr 2021 13:11:41 +0000
Message-ID: <119811.c823262201@nixpkgs.nixlore.dev>
In-Reply-To: <119811@nixpkgs.nixlore.dev>
References: <119811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119811#issuecomment-823262201
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj ok, here's the manual PR: https://github.com/NixOS/nixpkgs/pull/119952

re command to test: i think it would already go a long way to simply test if the xkbcomp's output file is present and not empty.
