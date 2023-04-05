From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apptainer: 1.1.5 -> 1.1.7, singularity: 3.10.4 -> 3.11.1 and add test image-hello-cowsay
Date: Wed, 05 Apr 2023 09:35:39 +0000
Message-ID: <224683.c1497198195@nixpkgs.nixlore.dev>
In-Reply-To: <224683@nixpkgs.nixlore.dev>
References: <224683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224683#issuecomment-1497198195
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo @SomeoneSerge Regarding the vulnerability in `scs-library-client` ([CVE-2022-23538](https://github.com/sylabs/scs-library-client/security/advisories/GHSA-7p8m-22h4-9pj7)),
*   The `singularity` on our release-21.11 branch is from hpcng/singularity (now apptainer/singularity) version 3.8.4. The version of `scs-library-client` it uses is 1.0.5. See https://github.com/apptainer/singularity/blob/v3.8.4/go.mod#L47
*   Does it affect the `singularity` on our stable branch?
*   Should we backport Apptainer and Singularity to the stable branch?
