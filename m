From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: Replace MRAN with Posit
Date: Tue, 07 Mar 2023 03:46:57 +0000
Message-ID: <219275.r1327594013@nixpkgs.nixlore.dev>
In-Reply-To: <219275@nixpkgs.nixlore.dev>
References: <219275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219275#pullrequestreview-1327594013
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The json package prints some junk to stdout which prevents piping the results to a file, e.g.,:
```
^M Found 1 records...^M Imported 1 records. Simplifying...             
# This file is generated from generate-r-packages.R. DO NOT EDIT.
...
```
Is there a way to silence it?
