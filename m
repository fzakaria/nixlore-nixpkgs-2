From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: Secrets provided in arguments are exposed to unprivileged users
Date: Tue, 25 Jan 2022 18:54:52 +0000
Message-ID: <156400.c1021505730@nixpkgs.nixlore.dev>
In-Reply-To: <156400@nixpkgs.nixlore.dev>
References: <156400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156400#issuecomment-1021505730
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to perform this operation securely is to use `LoadCredential` from systemd, see https://github.com/systemd/systemd/issues/15778
