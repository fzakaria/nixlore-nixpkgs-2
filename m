From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Tue, 14 Dec 2021 21:12:11 +0000
Message-ID: <105315.c994014613@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#issuecomment-994014613
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nuxeh/url-bot-rs/blob/1ccfadcf79b75ec186b7052fb06f028fc38edc3e/src/plugins/vimeo.rs#L119-L124
https://github.com/nuxeh/url-bot-rs/blob/bade0f41fc976be4e370d53b5247824b88b64a63/src/http.rs#L619-L627

These two want to bind to the same port, maybe that is the problem?
