From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 11.0.16 -> 12.0.1
Date: Tue, 31 Oct 2023 14:18:02 +0000
Message-ID: <260194.c1787311399@nixpkgs.nixlore.dev>
In-Reply-To: <260194@nixpkgs.nixlore.dev>
References: <260194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260194#issuecomment-1787311399
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm This Jetty package is updated by `nixpkgs-update`, which appears to get version information from repology.

If I were to add a top-level attribute for a secondary version of jetty (to mitigate API incompatabilities) my understanding is that `nixpkgs-update` would update both packages to the same version; The latest version. Is this correct? If so, it looks like my best bet is to add update scripts to both packages.
