From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 23 Apr 2022 07:16:19 +0000
Message-ID: <158486.c1107407764@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1107407764
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > By the way, what should we do to let users install the suided and non-suided singularity / apptainer side by side?
> 
> Do you think this will happen in practice? If you have SUID version you can always invoke namespaces with command line flags.

IIRC, there are some features (GPU-related) that prohibits non-root invocation on SUID-ed singularity builds. I saw it in the code once, but I cannot find it now. Maybe I have remembered it wrong, or the limitation is already removed.

Should there be such features, there would be use cases where non-SUID builds are nessesary.
