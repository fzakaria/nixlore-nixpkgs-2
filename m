From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.tensorflow` build failure on x86_64-linux as of `8a8c18b3`
Date: Fri, 05 Aug 2022 21:37:59 +0000
Message-ID: <185273.c1206899375@nixpkgs.nixlore.dev>
In-Reply-To: <185273@nixpkgs.nixlore.dev>
References: <185273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185273#issuecomment-1206899375
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #183172

How is the apache-beam issue related? Seems like tensorflow is failing in this case due to flatbuffers upgrade? 

EDIT: appears that this failure is caused by https://github.com/NixOS/nixpkgs/pull/182917.
