From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Wed, 20 Sep 2023 02:02:57 +0000
Message-ID: <252047.c1726772244@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#issuecomment-1726772244
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo - are you saying that visual mode is failing because of something with yarn? I was under the impression we needed more patching in the source files. From the glance I had, it looks like visual mode [needs to manage state files](https://github.com/rstudio/rstudio/blob/main/src/gwt/src/org/rstudio/studio/client/workbench/views/source/editors/text/visualmode/VisualModeEditingLocation.java#L38), and I wonder if that mechanic is working correctly in the nix'd build. I also see panmirror references in the same file.
