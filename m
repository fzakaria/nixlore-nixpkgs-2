From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sourcehut secrets
Date: Fri, 09 Jul 2021 08:40:21 +0000
Message-ID: <126090.c877020563@nixpkgs.nixlore.dev>
In-Reply-To: <126090@nixpkgs.nixlore.dev>
References: <126090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126090#issuecomment-877020563
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek Another option that would be possible without too much rework: 

We could just add an option to use a predefined settings file. In addition to to `services.sourcehut.settings` there could be a `services.sourcehut.configFilePath` or similar that just allows to use a static file as configuration. The `settings` and `configFilePath` options would be mutually exclusive.
