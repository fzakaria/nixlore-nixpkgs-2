From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-alertmanager: files owned by alertmanager:alertmanager are reset to root:root
Date: Mon, 09 Oct 2023 10:40:20 +0000
Message-ID: <259435.c1752764529@nixpkgs.nixlore.dev>
In-Reply-To: <259435@nixpkgs.nixlore.dev>
References: <259435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259435#issuecomment-1752764529
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly is the problem you are trying to solve here by placing stuff in /etc?

What I actually want to do is to give alertmanager access to an agenix secret that contains the smtp password - the `/etc` file was just because if I posted about agenix one could thing it's an agenix issue (I surely did at first).
