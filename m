From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 07 Feb 2021 21:02:39 +0000
Message-ID: <109561.c774762180@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-774762180
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, Element works. However, even with Element working, `matrix-dendrite.service` is restarting every 30 seconds due to a timeout. The example systemd service at https://github.com/matrix-org/dendrite/blob/master/docs/systemd/monolith-example.service is using `Type=simple`, is `Type=notify` really correct?
