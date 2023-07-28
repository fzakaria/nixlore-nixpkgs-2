From: "JGKle" <JGKle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Fri, 28 Jul 2023 18:06:00 +0000
Message-ID: <240509.c1656122709@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1656122709
X-GitHub-Login: JGKle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also getting `Error: Invalid value for 'CONFIG_PATH': File './config.yaml'`; the solution was just to give an *absolute* path to the repo, not relative.
