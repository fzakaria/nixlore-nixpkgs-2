From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: `forceSSL` breaks `enableACME`
Date: Thu, 18 Jan 2024 06:16:46 +0000
Message-ID: <239987.c1897869817@nixpkgs.nixlore.dev>
In-Reply-To: <239987@nixpkgs.nixlore.dev>
References: <239987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239987#issuecomment-1897869817
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I had something similar happen to me. I definitely was doing double-deploys, first without the virtualhost and only with the catchall for the challenge, and a second deploy with the virtualhost after the cert was generated.
