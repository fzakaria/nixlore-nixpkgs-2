From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: add patches for many related CVEs
Date: Tue, 21 Feb 2023 21:34:26 +0000
Message-ID: <217557.c1439121236@nixpkgs.nixlore.dev>
In-Reply-To: <217557@nixpkgs.nixlore.dev>
References: <217557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217557#issuecomment-1439121236
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm this set of patches don't appear to totally *solve*:

 - https://gitlab.com/libtiff/libtiff/-/issues/499
 - https://gitlab.com/libtiff/libtiff/-/issues/495
 - https://gitlab.com/libtiff/libtiff/-/issues/494
 - https://gitlab.com/libtiff/libtiff/-/issues/493
 - https://gitlab.com/libtiff/libtiff/-/issues/492

for me, but they do reduce its severity to a null pointer dereference. I'll leave a note upstream.
