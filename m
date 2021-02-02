From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Tue, 02 Feb 2021 09:49:20 +0000
Message-ID: <111330.c771510903@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-771510903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.knownVulnerabilities` breaks evaluation transitively, so I expect it's OK to leave some cases as they are (for fixing later by someone who cares about them... or removing).
