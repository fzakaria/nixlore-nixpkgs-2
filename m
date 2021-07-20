From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: License of package versus license of source/project and propagation of licenses
Date: Tue, 20 Jul 2021 16:32:51 +0000
Message-ID: <106471.c883532056@nixpkgs.nixlore.dev>
In-Reply-To: <106471@nixpkgs.nixlore.dev>
References: <106471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106471#issuecomment-883532056
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd probably be best to not propagate a certain *license* but *license properties*: i.e. `unfree` or `GPLInfected`, thus creating a new cumulative "license" for the entire closure.
