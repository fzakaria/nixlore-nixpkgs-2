From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: 20220726.1515.da8d1da -> 20220825.0828.c10f01f
Date: Fri, 04 Nov 2022 20:31:25 +0000
Message-ID: <198068.c1304193130@nixpkgs.nixlore.dev>
In-Reply-To: <198068@nixpkgs.nixlore.dev>
References: <198068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198068#issuecomment-1304193130
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, looks like backporting this to stable would need to drag an awful lot of qt6 stuff back with it. I'm considering marking jami with `knownVulnerabilities` in stable.
