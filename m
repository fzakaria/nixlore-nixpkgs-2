From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawPlugins: init
Date: Fri, 05 Jun 2020 15:56:20 +0000
Message-ID: <89547.c639593008@nixpkgs.nixlore.dev>
In-Reply-To: <89547@nixpkgs.nixlore.dev>
References: <89547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89547#issuecomment-639593008
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh This has come up a couple of times now, so thanks for doing it!

Two suggestions:
- Rename the file to DAW-plugins, to be consistent with the package name.
 - Include all dssi, ladspa, lxvst and vst plugins, because the DAW's usually support all, or most of these, and a lot of plugins include multiple formats in the same repo.
