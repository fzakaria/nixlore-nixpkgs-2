From: "phenax" <phenax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: 'stdbool.h' file not found while building a rust application
Date: Sat, 29 May 2021 15:50:02 +0000
Message-ID: <124163.c850854609@nixpkgs.nixlore.dev>
In-Reply-To: <124163@nixpkgs.nixlore.dev>
References: <124163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124163#issuecomment-850854609
X-GitHub-Login: phenax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed this issue by adding `nativeBuildInputs = [ clang ];`
