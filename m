From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 15 Dec 2023 15:50:13 +0000
Message-ID: <225513.r1784424544@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#pullrequestreview-1784424544
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Implementation is complicated, but we can improve that later. The document is easy to follow, played with [Plots](https://docs.juliaplots.org/stable/#Plots-powerful-convenience-for-visualization-in-Julia) and it works. Regarding the API design, since we are using IFD and it's expensive to construct the attrset beforehand, I'm happy with the current approach. This is a final call for comments and I will merge in 3 days if no objections.

And once again thank @thomasjm and everyone in this thread for your efforts.

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
