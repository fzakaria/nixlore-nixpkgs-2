From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.5.3 -> 4.0.2
Date: Tue, 15 Nov 2022 12:34:05 +0000
Message-ID: <199869.c1315249258@nixpkgs.nixlore.dev>
In-Reply-To: <199869@nixpkgs.nixlore.dev>
References: <199869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199869#issuecomment-1315249258
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some eyeballs, I'll list a few things here that I believe are relevant from the upstream changelog. Hope that's fine :)

### Relevant points from the update notes from https://github.com/mastodon/mastodon/releases/tag/v4.0.0:

* [x] Ruby 3.0.4
* [x] Does sidekiq automatically have an `ingress` queue after upgrade?

#### Possibly to be added to the NixOS changelog

* [x] A database backup is recommended. Maybe there is a simple command we could quote. Something like `pg_dump -Fc -U postgres postgres > name_of_the_backup.dump` (taken from update notes)
* [x] If users customize sidekiq queues, they need to make sure they have an `ingress` queue.

## Sundry

* [x] Feel free to add me as a maintainer. (I'm still learning about maintaining mastodon as you can see though)
