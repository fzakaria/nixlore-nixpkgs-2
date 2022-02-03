From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Assorted python updates related to python310
Date: Thu, 03 Feb 2022 14:52:19 +0000
Message-ID: <154197.c1029069159@nixpkgs.nixlore.dev>
In-Reply-To: <154197@nixpkgs.nixlore.dev>
References: <154197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154197#issuecomment-1029069159
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running nixpkgs-review the only packages that fail to build are the following

   * python310Packages.caffe
   * python310Packages.fenics
   * python310Packages.fipy
   * python310Packages.nilearn
   * python310Packages.qiskit-aqua
   * python310Packages.qiskit-nature
   * python310Packages.spacy
   * python310Packages.textacy
   * python310Packages.thinc
   * python39Packages.fenics
   * python39Packages.qiskit 
   * python39Packages.spacy
   * python39Packages.spacy-transformers
   * python39Packages.textacy
   * python39Packages.thinc

All of those packages fail to build on master so no regressions in this PR as far as I can tell.
