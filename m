From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Thu, 03 Feb 2022 19:12:09 +0000
Message-ID: <158025.c1029312957@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1029312957
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the same issue. My temporary fix is to hold swaylock back to the commit before sway 1.7 was introduced, 2e719d1cdab9e81750c19425a1f5c7678b5e73ad (I also use 1.6 because of the chromium regression.)
