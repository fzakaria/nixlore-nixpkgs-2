From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: Improve socket handling
Date: Wed, 06 Oct 2021 09:58:20 +0000
Message-ID: <140668.c935881083@nixpkgs.nixlore.dev>
In-Reply-To: <140668@nixpkgs.nixlore.dev>
References: <140668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140668#issuecomment-935881083
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the service was changed and the service was active, both were stopped and the socket got restarted

I was expecting you to say that the service was untouched in this scenario. Isn't one of the benefits of socket activation that the socket can stay up and queue connections while the service restarts?
