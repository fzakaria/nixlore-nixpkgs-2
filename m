From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: enable linkable runtime on aarch64-linux
Date: Sun, 31 Oct 2021 20:24:53 +0000
Message-ID: <144025.c955785899@nixpkgs.nixlore.dev>
In-Reply-To: <144025@nixpkgs.nixlore.dev>
References: <144025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144025#issuecomment-955785899
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see. Will investigate this further, but closing this atm. 

Seems like this feature is working on aarch64, but SBCL have to be patched in order to make it compile. The best approach is probably to wait for this to be fixed upstream. Patching it here would probably just result in a lot of future headache etc.
