From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.20.4+k3s1 -> 1.20.5+k3s1
Date: Thu, 08 Apr 2021 17:09:12 +0000
Message-ID: <118822.c815992504@nixpkgs.nixlore.dev>
In-Reply-To: <118822@nixpkgs.nixlore.dev>
References: <118822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118822#issuecomment-815992504
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add the suggestion from the bot?

* Moved 'makeWrapper' from buildInputs to nativeBuildInputs. [Ok]
* Haven't moved 'util-linux' because it seems to be a kubelet runtime dependency. As I am not acquainted with internals of this I'd prefer leaving it as it is.
  * How can the bot be notified of this?
