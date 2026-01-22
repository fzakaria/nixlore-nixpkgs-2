From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Google Authenticator TOTP for sshd
Date: Thu, 22 Jan 2026 09:37:16 +0000
Message-ID: <115044.c3783438907@nixpkgs.nixlore.dev>
In-Reply-To: <115044@nixpkgs.nixlore.dev>
References: <115044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115044#issuecomment-3783438907
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this one as well and I would also consider this a bug and it's rather nontrivial to debug at that. So, at the very least I'd suggest to add a big fat warning/error message during evaluation with the small suggested fix. I'd assume it's a rather common setup to do google-authenticator with keys and disabled passwords.
