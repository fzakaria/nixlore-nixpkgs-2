From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Thu, 23 Mar 2023 14:23:37 +0000
Message-ID: <105221.c1481291987@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1481291987
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's create another issue about non-working plugins.

On Thu, Mar 23, 2023 at 2:21 PM Ketzacoatl ***@***.***> wrote:

> At this point, we can install the datadog-agent (v7) with nixos config.
> The service installs and runs as a systemd service. I can even see the
> agent register itself with datadoghq and send meta data.
>
> However, it seems as though the agent's plugins are not all installed or
> available, and a lot of integrations don't work. In my testing, the docker
> integration is an easy example. The process checks seem to be another.
>
> Question: do we close this issue and start a new one about the plugins not
> installing correctly, or do we resolve that in this issue? What do we need
> to do to include the agent's plugin/integration files with the agent
> install so they can be used by the agent?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1481288713>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA63A6FJ2IMANAJZ7PC4ETW5RL7XANCNFSM4UFWU7WQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
