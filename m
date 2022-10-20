From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: acme-related improvements migrated from sources linked in PR description.
Date: Thu, 20 Oct 2022 15:06:57 +0000
Message-ID: <196939.c1285706550@nixpkgs.nixlore.dev>
In-Reply-To: <196939@nixpkgs.nixlore.dev>
References: <196939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196939#issuecomment-1285706550
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add this comment?:
```
# Hide /acme-challenge subdirectory and return 404 on all requests.
# It is somewhat more secure than letting Nginx return 403.
```
