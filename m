From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2020.Q4.6: Internal compiler error
Date: Thu, 17 Dec 2020 10:28:36 +0000
Message-ID: <107017.c747352813@nixpkgs.nixlore.dev>
In-Reply-To: <107017@nixpkgs.nixlore.dev>
References: <107017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107017#issuecomment-747352813
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can just do `diff -u /nix/store/wzh1zdzv3lwrj1j6hscjr5j89xl58if9-amdvlk-2020.Q4.6.drv /nix/store/wzh1zdzv3lwrj1j6hscjr5j89xl58if9-amdvlk-2020.Q4.6.drv`.
Well, the output might be unreadable because the file is only a single line, but it should show the difference ;)
