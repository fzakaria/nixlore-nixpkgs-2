From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitlab.enable causes `PostgreSQL >=12 is required to run GitLab 14.`
Date: Mon, 28 Jun 2021 07:02:49 +0000
Message-ID: <128304.c869414868@nixpkgs.nixlore.dev>
In-Reply-To: <128304@nixpkgs.nixlore.dev>
References: <128304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128304#issuecomment-869414868
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course we would like to prevent things like this being necessary, but an upstream project changed its requirements and we needed you to do the migration, since state management can only be automated to some degree.
Maintaining different versions of GitLab would be possible if GitLab delivered security updates for old major versions, but as far as I'm aware they don't deliver any security updates 2-3 months after the new version was released.
This means there is no way around this manual migration in order to keep you supplied with security upgrades for all your services and we will also have to do the same for GitLab users on the stable 21.05 branch.
