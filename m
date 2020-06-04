From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wtforms: 2.1 -> 2.3.1
Date: Thu, 04 Jun 2020 21:45:31 +0000
Message-ID: <89507.r424857875@nixpkgs.nixlore.dev>
In-Reply-To: <89507@nixpkgs.nixlore.dev>
References: <89507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89507#pullrequestreview-424857875
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/89507
9 packages failed to build:
apache-airflow buku python27Packages.flask-admin python27Packages.ihatemoney python37Packages.flask-admin python37Packages.ihatemoney python38Packages.apache-airflow python38Packages.flask-admin python38Packages.ihatemoney

16 packages built:
etesync-dav python27Packages.flask-mongoengine python27Packages.flask_ldap_login python27Packages.flask_wtf python27Packages.wtf-peewee python27Packages.wtforms python37Packages.flask-appbuilder python37Packages.flask-mongoengine python37Packages.flask_wtf python37Packages.wtf-peewee python37Packages.wtforms python38Packages.flask-appbuilder python38Packages.flask-mongoengine python38Packages.flask_wtf python38Packages.wtf-peewee python38Packages.wtforms
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
