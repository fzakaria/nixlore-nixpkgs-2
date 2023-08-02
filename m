From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 2.1.1 -> 2.2.0
Date: Wed, 02 Aug 2023 09:30:59 +0000
Message-ID: <243630.r1558600097@nixpkgs.nixlore.dev>
In-Reply-To: <243630@nixpkgs.nixlore.dev>
References: <243630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243630#pullrequestreview-1558600097
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The Kafka client libraries that depend on librdkafka have to be upgraded along with this to avoid breaking them. The Python library (confluent-kafka) is currently broken, see #246744
