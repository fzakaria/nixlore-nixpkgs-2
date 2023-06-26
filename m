From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 26 Jun 2023 20:25:37 +0000
Message-ID: <187032.c1608194854@nixpkgs.nixlore.dev>
In-Reply-To: <187032@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#issuecomment-1608194854
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm tired of waiting for shap to fail building. Not fixing it anymore, i'll just disable the relevant test if it is broken.

Not bumping gradio version this time either, since they have done major changes which introduces a chicken-and-the-egg circular dependency problem. I'll solve that in a follow-up pr along with possibly mixing the github and pypi sources.

@ofborg build python3Packages.gradio
