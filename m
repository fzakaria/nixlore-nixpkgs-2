From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joycond: init at unstable-2021-03-27
Date: Mon, 15 Mar 2021 16:07:08 +0000
Message-ID: <107099.c799541694@nixpkgs.nixlore.dev>
In-Reply-To: <107099@nixpkgs.nixlore.dev>
References: <107099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107099#issuecomment-799541694
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also probably want to patch the `joycond.service` file since it hardcodes the path to the joycond executable.
