From: "Foxboron" <Foxboron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-tpm: init at unstable-2023-05-02
Date: Tue, 18 Jul 2023 12:33:16 +0000
Message-ID: <237801.c1640127967@nixpkgs.nixlore.dev>
In-Reply-To: <237801@nixpkgs.nixlore.dev>
References: <237801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237801#issuecomment-1640127967
X-GitHub-Login: Foxboron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I didn't know if there will be a stable release any time soon.

You can just ask. I'm *extremely* reachable over email, matrix, IRC and whatever platform. This is a bad reason for packaging experimental software.

>Also, people know it's unstable/experimental by the version name (unstable-*). 

Unstable/experimental implies the distro is unstable or experimental, not that the packaged software is.

>And you kinda just expect people to go to the software's page and read about it and its state before using it, especially for security related software.

I... think this is bogus. nixpkgs works as a software library and framework. People are using code to interface with the software. There is already code using age for credential encryption in NixOS and if people add `tpm = true;` to a config they would not be able to figure out the intent of `age-plugin-tpm`.
