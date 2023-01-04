From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: start app in background
Date: Wed, 04 Jan 2023 12:34:43 +0000
Message-ID: <208948.c1370874187@nixpkgs.nixlore.dev>
In-Reply-To: <208948@nixpkgs.nixlore.dev>
References: <208948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208948#issuecomment-1370874187
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can actually work around the chat history issue by copying over the old state directory to the new location. basically swap "path/to/Signal" for "path/to/Signal Beta"

EDIT: there are a few other reasons, but this was one that pushed me to package the beta app, dev is just pretty slow upstream
