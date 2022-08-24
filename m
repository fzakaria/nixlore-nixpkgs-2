From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia_x11_vulkan_beta: 470.62.13 -> 515.49.14
Date: Wed, 24 Aug 2022 16:00:44 +0000
Message-ID: <188191.c1225922762@nixpkgs.nixlore.dev>
In-Reply-To: <188191@nixpkgs.nixlore.dev>
References: <188191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188191#issuecomment-1225922762
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Up @Kiskae - I can't mark you for review :sweat_smile: 

Notes:
- You won't be able to use the following extensions until #187918 [hits unstable](https://nixpk.gs/pr-tracker.html?pr=187918):

    VK_EXT_non_seamless_cube_map
    VK_EXT_metal_objects
    VK_EXT_shader_module_identifier
    VK_EXT_multisampled_render_to_single_sampled
    VK_EXT_pipeline_robustness
    VK_QCOM_tile_properties
    VK_QCOM_image_processing
    VK_SEC_amigo_profiling
    VK_EXT_attachment_feedback_loop_layout

- You won't be able to use the following **older** extensions until #185671 [hits unstable](http://nixpk.gs/pr-tracker.html?pr=185671):

    VK_KHR_fragment_shader_barycentric
    VK_AMD_shader_early_and_late_fragment_tests
    VK_EXT_image_compression_control
    VK_EXT_pipeline_properties
    VK_EXT_subpass_merge_feedback
    VK_KHR_ray_tracing_maintenance1
