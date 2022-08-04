From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.noisetorch.enable option doesn't add noisetorch package to environment.systemPackages
Date: Thu, 04 Aug 2022 18:45:53 +0000
Message-ID: <183069.c1205644246@nixpkgs.nixlore.dev>
In-Reply-To: <183069@nixpkgs.nixlore.dev>
References: <183069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183069#issuecomment-1205644246
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like written on the PR if you could point me to any solution not doing it that way i would be very appreciative. When i look thru other occurences for `security.wrappers` in the repository i can just find either having it "missing" to add to  `environment.systemPackages` or adding it the same way the PR did. 
If there is any other way, i would be happy to apply that, but cant find any.

edit:
digged a bit around on my system and basically ever program, which is on the path via a security wrapper is also available on the `PATH` under `/run/current-system/sw/{bin,sbin}`. So still any input is welcome.
