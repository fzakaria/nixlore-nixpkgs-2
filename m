From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 102: imagemagick-6.9.12-12: 45 advisories [9.8]
Date: Mon, 31 May 2021 06:19:29 +0000
Message-ID: <124642.c851217517@nixpkgs.nixlore.dev>
In-Reply-To: <124642@nixpkgs.nixlore.dev>
References: <124642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124642#issuecomment-851217517
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to exclude imagemagick6 from vulnerability roundups? The CVEs are inaccurate for legacy versions.

@dotlambda In my opinion the problem is not that the NVD is "just inaccurate" for legacy versions, but that these inaccuracies aren't fixed. As you can see in #113454 I've added a lot of comments with proposed fixed versions for the legacy Imagemagick6. The NIST has been very responsive and usually changed the NVD entries in a few days to incorporate these fixes. Except for the last batch which is still pending (and a few unproved "later introduced" CVE's) they accepted all proposals.
