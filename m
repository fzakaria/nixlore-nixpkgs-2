From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix Darwin cross infinite recursion
Date: Mon, 14 Jun 2021 18:56:51 +0000
Message-ID: <126844.c860917677@nixpkgs.nixlore.dev>
In-Reply-To: <126844@nixpkgs.nixlore.dev>
References: <126844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126844#issuecomment-860917677
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I think we need to solve this differently. I fear that this workaround which only tackles one specific case may not be enough in the long run. I'll try to have a look at the new trace tomorrow and see if I can come up with anything.

I think at the very least we should keep #126829 (with a modified title) open for now.
