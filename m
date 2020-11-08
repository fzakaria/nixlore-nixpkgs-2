From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: Service starts up before network; and doesn't shutdown properly
Date: Sun, 08 Nov 2020 20:06:21 +0000
Message-ID: <103158.c723658786@nixpkgs.nixlore.dev>
In-Reply-To: <103158@nixpkgs.nixlore.dev>
References: <103158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103158#issuecomment-723658786
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For number 2, would not a `KillMode=control-group` be enough in the service unit?
