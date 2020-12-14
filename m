From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Mon, 14 Dec 2020 19:57:36 +0000
Message-ID: <106888.c744674592@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#issuecomment-744674592
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. My reasoning at the time was that you might want to enable CUDA support without enabling OptiX, however, as you mentioned those cases would be quite rare. I think integrating the OptiX into the CUDA setting is the way to go, since it removes a useless setting (optixSupport), and anyone wanting to use OptiX would only have to update nixpkgs and not fiddle with another override setting.

I'm guessing I delete the pull request and open a new one with the changes, or can I simply add another commit to the existing pull request?
Also, do you (@InternetUnexplorer) have the authority to merge this when you're satisfied, or does someone "higher ranked" have to do that?
This is my first contribution, hence my lack of experience.
