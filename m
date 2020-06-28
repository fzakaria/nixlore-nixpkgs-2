From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: init module
Date: Sun, 28 Jun 2020 18:10:45 +0000
Message-ID: <91734.c650802014@nixpkgs.nixlore.dev>
In-Reply-To: <91734@nixpkgs.nixlore.dev>
References: <91734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91734#issuecomment-650802014
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service will fail to run if the necessary configuration is missing- several property files and `standalone.xml` in the configuration directory:
```
├── configuration
│   ├── application-roles.properties
│   ├── application-users.properties
│   ├── logging.properties
│   ├── mgmt-groups.properties
│   ├── mgmt-users.properties
│   └──  standalone.xml
├──  data
....
```
