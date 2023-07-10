From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bup: 0.32 -> 0.33.2
Date: Mon, 10 Jul 2023 15:36:20 +0000
Message-ID: <242049.c1629210261@nixpkgs.nixlore.dev>
In-Reply-To: <242049@nixpkgs.nixlore.dev>
References: <242049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242049#issuecomment-1629210261
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for maintainership: I don't have any direct connection to bup. I don't use it and don't have a setup to test it easily. I only care because git-annex depends on it and its build is therefore transitively broken on Darwin rn.

Best I could do is test the build and basic execution but I feel ofBorg is sufficient for a smoke check. It detected the build error btw, it just doesn't log that as a CI failure which means it wasn't red. Perhaps because it can't differentiate between intended eval failure and unintended build failure, I don't know.  
You really have to make sure to check ofBorg manually. I forget to do that all the time too.
