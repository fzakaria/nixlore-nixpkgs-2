From: "stratdev3" <stratdev3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker running sh command inside a podman container do not return to prompt
Date: Fri, 18 Nov 2022 14:18:00 +0000
Message-ID: <201630.c1320052392@nixpkgs.nixlore.dev>
In-Reply-To: <201630@nixpkgs.nixlore.dev>
References: <201630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201630#issuecomment-1320052392
X-GitHub-Login: stratdev3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac 

> 1. any kind of mismatch between podman's docker compat

it is not.

> 2. You're not using -it to retain an interactive tty

Did you just run the command i post ?
Test in another distro, like ubuntu, and you will understand the underlying bug : after the `docker run --rm node sh -c "echo hello"`, i should return to prompt.
