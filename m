From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent-metrics: init at 5.2.1, nixos/prometheus-buildkite-agent-exporter: init
Date: Fri, 16 Jul 2021 16:06:22 +0000
Message-ID: <130291.c881557307@nixpkgs.nixlore.dev>
In-Reply-To: <130291@nixpkgs.nixlore.dev>
References: <130291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130291#issuecomment-881557307
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc deployed this to one of his machines and it worked great:
```
buildkite_queues_scheduled_jobs_count{queue="default"} 0
buildkite_queues_waiting_jobs_count{queue="default"} 0
buildkite_total_busy_agent_count 1
```
