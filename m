From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-assume-role: init at 0.3.2
Date: Wed, 25 Jan 2023 20:38:51 +0000
Message-ID: <208952.c1404196510@nixpkgs.nixlore.dev>
In-Reply-To: <208952@nixpkgs.nixlore.dev>
References: <208952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208952#issuecomment-1404196510
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package seems to be abandoned by upstream, and there is builtin support for assuming roles in awscli: https://awscli.amazonaws.com/v2/documentation/api/latest/reference/sts/assume-role.html

Yes, the AWS CLI can fulfill the step of calling the API to request a token. assume-role provides some extra conveniences, such as:

* parsing your config files so you can use a human-readable profile name
* requesting and using a multi-factor authentication code, if necessary
* setting the appropriate environment variables with the resulting access key etc
