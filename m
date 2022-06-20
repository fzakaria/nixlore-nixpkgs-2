From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 10:40:13 +0000
Message-ID: <158486.c1160286521@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1160286521
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > "$out/bin/run-singularity"?
> 
> Why, Upstream kept it, so should we I think. And I'm not really aware of a use-case to deploy both apptainer and singularity side by side either

I agree, it's kept by upstream so we should try not to remove it and potentially create issues for users.

> Thats fine. We drop old stuff all the time and are not fully backwards compatible. We already have a section in the changelog that things changed and might break, so it should be fine.

We do, but in this case the apptainer fork is very recent. None of the HPC facilities I'm currently using have begun migrating to apptainer, so seems a bit premature to drop singularity. We should keep it around while 3.8 is receiving updates.
