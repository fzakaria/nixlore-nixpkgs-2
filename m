From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Wed, 18 May 2022 12:50:43 +0000
Message-ID: <172928.c1129966253@nixpkgs.nixlore.dev>
In-Reply-To: <172928@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#issuecomment-1129966253
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me, but I don't really know anything about this type of node.js app packaging. E.g. why the `package.json` can't be fetched/taken from `src`. Would that lead to IFD?

If anyone else is knowledgeable about this kind of stuff, feel free to approve, then I'll merge.
