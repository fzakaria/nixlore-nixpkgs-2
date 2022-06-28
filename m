From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services/jenkins: Introduce declarative credentials management
Date: Tue, 28 Jun 2022 13:40:04 +0000
Message-ID: <121958.c1168740454@nixpkgs.nixlore.dev>
In-Reply-To: <121958@nixpkgs.nixlore.dev>
References: <121958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121958#issuecomment-1168740454
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: I came across https://www.jenkins.io/projects/jcasc/ (Jenkins Configuration as Code) today. It creates a bit of a bootstrap issue, as you need to first install the plugin (jenkinsPlugins2Nix is not broken now btw), but seems to help making Jenkins setups more declarative.
