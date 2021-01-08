From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Fri, 08 Jan 2021 21:00:36 +0000
Message-ID: <107834.c756995696@nixpkgs.nixlore.dev>
In-Reply-To: <107834@nixpkgs.nixlore.dev>
References: <107834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834#issuecomment-756995696
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we remove the alias `fish-foreign-env` -> `fishPlugins.foreign-env` so that the evaluation fails instead of having runtime breakage? Those packages aren't compatible due to the directory layout changes, so I'm not sure that it made sense to have that alias in the first place.
